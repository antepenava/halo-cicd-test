-- liquibase formatted sql
-- changeset AUDSYS:1764243442576 stripComments:false  logicalFilePath:HALO-Codebase\audsys\object_grants\object_grants_as_grantor.audsys.view.unified_audit_trail.sql
-- sqlcl_snapshot src/database/audsys/object_grants/object_grants_as_grantor.audsys.view.unified_audit_trail.sql:null:6a50729c68d117dc356ab5e59c1d663a602ab3d6:create

grant select on audsys.unified_audit_trail to halodb;

