-- liquibase formatted sql
-- changeset HALO:1764246145934 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_mart_err_log.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_mart_err_log.sql:null:80a0149513e2cd3eabf2d9811033c8d1175b602d:create

grant select on halo.seq_mart_err_log to halodb;

