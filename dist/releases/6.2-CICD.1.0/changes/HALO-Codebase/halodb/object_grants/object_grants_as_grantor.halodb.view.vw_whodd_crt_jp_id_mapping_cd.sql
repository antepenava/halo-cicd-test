-- liquibase formatted sql
-- changeset HALODB:1764246603495 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_whodd_crt_jp_id_mapping_cd.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_whodd_crt_jp_id_mapping_cd.sql:null:b2aa6350c1b3a97ef627533a450bcc5bef654731:create

grant delete on halodb.vw_whodd_crt_jp_id_mapping_cd to halo;

grant insert on halodb.vw_whodd_crt_jp_id_mapping_cd to halo;

grant select on halodb.vw_whodd_crt_jp_id_mapping_cd to halo;

grant select on halodb.vw_whodd_crt_jp_id_mapping_cd to interface_datamart;

grant update on halodb.vw_whodd_crt_jp_id_mapping_cd to halo;

