-- liquibase formatted sql
-- changeset HALODB:1764246603281 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_whodd_crt_jp_atc_cd.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_whodd_crt_jp_atc_cd.sql:null:432ed1c4b7964aadd0552587739d4e191bb6048b:create

grant delete on halodb.vw_whodd_crt_jp_atc_cd to halo;

grant insert on halodb.vw_whodd_crt_jp_atc_cd to halo;

grant select on halodb.vw_whodd_crt_jp_atc_cd to halo;

grant select on halodb.vw_whodd_crt_jp_atc_cd to interface_datamart;

grant update on halodb.vw_whodd_crt_jp_atc_cd to halo;

