-- liquibase formatted sql
-- changeset HALODB:1764246603325 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_whodd_crt_jp_concatenated.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_whodd_crt_jp_concatenated.sql:null:03246967dd059b137566ac45f010eddcd3dab7a1:create

grant delete on halodb.vw_whodd_crt_jp_concatenated to halo;

grant insert on halodb.vw_whodd_crt_jp_concatenated to halo;

grant select on halodb.vw_whodd_crt_jp_concatenated to halo with grant option;

grant select on halodb.vw_whodd_crt_jp_concatenated to interface_datamart with grant option;

grant update on halodb.vw_whodd_crt_jp_concatenated to halo;

