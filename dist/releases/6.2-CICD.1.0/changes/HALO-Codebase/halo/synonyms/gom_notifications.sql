-- liquibase formatted sql
-- changeset HALO:1764328973279 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_notifications.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_notifications.sql:null:31a4dc6b5c06b751f6de326c1c654a0c7a1fa7d9:create

create or replace editionable synonym halo.gom_notifications for halodb.vw_gom_notifications;

