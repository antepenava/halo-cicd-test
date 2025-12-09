-- liquibase formatted sql
-- changeset HALODB:1764246603534 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_whodd_crt_jp_id_type.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_whodd_crt_jp_id_type.sql:null:743bee8081e870877c5d53bab286ccc3c4231300:create

grant delete on halodb.vw_whodd_crt_jp_id_type to halo;

grant insert on halodb.vw_whodd_crt_jp_id_type to halo;

grant select on halodb.vw_whodd_crt_jp_id_type to halo with grant option;

grant select on halodb.vw_whodd_crt_jp_id_type to interface_datamart with grant option;

grant update on halodb.vw_whodd_crt_jp_id_type to halo;

