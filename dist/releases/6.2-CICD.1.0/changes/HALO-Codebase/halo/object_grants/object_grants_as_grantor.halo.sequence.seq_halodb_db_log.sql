-- liquibase formatted sql
-- changeset HALO:1764246145000 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_halodb_db_log.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_halodb_db_log.sql:null:0112fe84330a8492229a92f5300e228a4a8a49f2:create

grant select on halo.seq_halodb_db_log to halodb;

