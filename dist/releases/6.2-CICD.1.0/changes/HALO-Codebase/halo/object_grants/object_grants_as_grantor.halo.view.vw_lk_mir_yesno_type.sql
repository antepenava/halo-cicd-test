-- liquibase formatted sql
-- changeset HALO:1764246160783 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.view.vw_lk_mir_yesno_type.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.view.vw_lk_mir_yesno_type.sql:null:a9ca22881df54fb106a2cc6c5b79719961f13e92:create

grant select on halo.vw_lk_mir_yesno_type to interface_datamart;

