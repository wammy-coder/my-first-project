import 'dart:io';

import 'package:mailer/mailer.dart' as mailer;
import 'package:mailer/smtp_server/gmail.dart';

import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';
import 'package:serverpod_auth_idp_server/providers/email.dart';

import 'src/generated/endpoints.dart';
import 'src/generated/protocol.dart';
import 'src/web/routes/app_config_route.dart';
import 'src/web/routes/root.dart';

/// The starting point of the Serverpod server.
void run(List<String> args) async {
  // Initialize Serverpod and connect it with your generated code.
  final pod = Serverpod(args, Protocol(), Endpoints());

  // Initialize authentication services for the server.
  // Token managers will be used to validate and issue authentication keys,
  // and the identity providers will be the authentication options available for users.
  pod.initializeAuthServices(
    tokenManagerBuilders: [
      // Use JWT for authentication keys towards the server.
      JwtConfigFromPasswords(),
    ],
    identityProviderBuilders: [
      // Configure the email identity provider for email/password authentication.
      EmailIdpConfigFromPasswords(
        maxPasswordResetAttempts: pod.runMode == 'development'
            ? RateLimit(
                maxAttempts: 20,
                timeframe: Duration(minutes: 10),
              )
            : RateLimit(
                maxAttempts: 3,
                timeframe: Duration(hours: 1),
              ),
        sendRegistrationVerificationCode: _sendRegistrationCode,
        sendPasswordResetVerificationCode: _sendPasswordResetCode,
      ),
    ],
  );

  // Setup a default page at the web root.
  // These are used by the default page.
  pod.webServer.addRoute(RootRoute(), '/');
  pod.webServer.addRoute(RootRoute(), '/index.html');

  // Serve all files in the web/static relative directory under /.
  // These are used by the default web page.
  final root = Directory(Uri(path: 'web/static').toFilePath());
  pod.webServer.addRoute(StaticRoute.directory(root));

  // Setup the app config route.
  // We build this configuration based on the servers api url and serve it to
  // the flutter app.
  pod.webServer.addRoute(
    AppConfigRoute(apiConfig: pod.config.apiServer),
    '/app/assets/assets/config.json',
  );

  // Checks if the flutter web app has been built and serves it if it has.
  final appDir = Directory(Uri(path: 'web/app').toFilePath());
  if (appDir.existsSync()) {
    // Serve the flutter web app under the /app path.
    pod.webServer.addRoute(
      FlutterRoute(
        Directory(
          Uri(path: 'web/app').toFilePath(),
        ),
      ),
      '/app',
    );
  } else {
    // If the flutter web app has not been built, serve the build app page.
    pod.webServer.addRoute(
      StaticRoute.file(
        File(
          Uri(path: 'web/pages/build_flutter_app.html').toFilePath(),
        ),
      ),
      '/app/**',
    );
  }

  // Start the server.
  await pod.start();
}

Future<void> _sendTourViaEmail({
  required String email,
  required String subject,
  required String code,
}) async {
  final sender = Platform.environment['TOURVIA_SMTP_EMAIL']?.trim();

  final appPassword = Platform.environment['TOURVIA_SMTP_APP_PASSWORD']
      ?.replaceAll(' ', '')
      .trim();

  if (sender == null ||
      sender.isEmpty ||
      appPassword == null ||
      appPassword.isEmpty) {
    throw StateError(
      'TourVia email sender is not configured.',
    );
  }

  final message = mailer.Message()
    ..from = mailer.Address(sender, 'TourVia')
    ..recipients.add(email)
    ..subject = subject
    ..text =
        'TourVia\n\n'
        'Your verification code is: $code\n\n'
        'Do not share this code with anyone.';

  await mailer.send(
    message,
    gmail(sender, appPassword),
  );
}

Future<void> _sendRegistrationCode(
  Session session, {
  required String email,
  required UuidValue accountRequestId,
  required String verificationCode,
  required Transaction? transaction,
}) async {
  await _sendTourViaEmail(
    email: email,
    subject: 'Verify your TourVia account',
    code: verificationCode,
  );

  session.log('[EmailIdp] Registration email sent.');
}

Future<void> _sendPasswordResetCode(
  Session session, {
  required String email,
  required UuidValue passwordResetRequestId,
  required String verificationCode,
  required Transaction? transaction,
}) async {
  await _sendTourViaEmail(
    email: email,
    subject: 'Reset your TourVia password',
    code: verificationCode,
  );

  session.log('[EmailIdp] Password reset email sent.');
}
