-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329948440 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\synonyms\prohalo_authenticator.sql
-- sqlcl_snapshot src/database/interface_datamart/synonyms/prohalo_authenticator.sql:null:57ee6d82d43f5d472bf4a1b2e9989412754d6b3d:create

create or replace editionable synonym interface_datamart.prohalo_authenticator for halodb.prohalo_authenticator;

