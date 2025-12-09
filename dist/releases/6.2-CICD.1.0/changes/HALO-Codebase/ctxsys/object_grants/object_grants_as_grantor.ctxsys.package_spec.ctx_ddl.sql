-- liquibase formatted sql
-- changeset CTXSYS:1764243442650 stripComments:false  logicalFilePath:HALO-Codebase\ctxsys\object_grants\object_grants_as_grantor.ctxsys.package_spec.ctx_ddl.sql
-- sqlcl_snapshot src/database/ctxsys/object_grants/object_grants_as_grantor.ctxsys.package_spec.ctx_ddl.sql:null:2d51e7924bba7f46d1bcccec5dc458d795d982fd:create

grant execute on ctxsys.ctx_ddl to halo with grant option;

grant execute on ctxsys.ctx_ddl to halodb with grant option;

