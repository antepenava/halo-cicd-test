-- liquibase formatted sql
-- changeset HALODB:1764246603454 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_whodd_crt_jp_id_mapping.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_whodd_crt_jp_id_mapping.sql:null:e463447d05918e52d1ffb1ae49a2ce74d4ba4264:create

grant delete on halodb.vw_whodd_crt_jp_id_mapping to halo;

grant insert on halodb.vw_whodd_crt_jp_id_mapping to halo;

grant select on halodb.vw_whodd_crt_jp_id_mapping to halo with grant option;

grant select on halodb.vw_whodd_crt_jp_id_mapping to interface_datamart with grant option;

grant update on halodb.vw_whodd_crt_jp_id_mapping to halo;

