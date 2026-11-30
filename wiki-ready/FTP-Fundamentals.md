# FTP Fundamentals

## Overview
FTP is a file-transfer protocol with a control channel and data-transfer connections.

## Concepts
- Control connection
- Data connection
- Active and passive modes
- Authentication
- Directory and file operations

## Security Limitations
Traditional FTP does not encrypt credentials or file content by default.

## Lab
Review FTP architecture and identify where sensitive data may be exposed.

## Defensive Guidance
Avoid transmitting credentials or sensitive data over plaintext FTP. Prefer SFTP or properly configured encrypted alternatives.
