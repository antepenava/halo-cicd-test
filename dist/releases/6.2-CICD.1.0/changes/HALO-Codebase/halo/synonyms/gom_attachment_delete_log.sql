-- liquibase formatted sql
-- changeset HALO:1764328962442 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_attachment_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_attachment_delete_log.sql:null:7187e1d0ec2e6135f8eef79eaf21484fa06a8594:create

create or replace editionable synonym halo.gom_attachment_delete_log for halodb.vw_gom_attachment_delete_log;

