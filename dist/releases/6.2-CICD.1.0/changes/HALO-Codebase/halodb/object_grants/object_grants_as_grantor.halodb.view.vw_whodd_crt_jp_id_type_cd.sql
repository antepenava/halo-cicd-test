-- liquibase formatted sql
-- changeset HALODB:1764246603573 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_whodd_crt_jp_id_type_cd.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_whodd_crt_jp_id_type_cd.sql:null:00c666799a0015df199c634c836906be0e6dfa51:create

grant delete on halodb.vw_whodd_crt_jp_id_type_cd to halo;

grant insert on halodb.vw_whodd_crt_jp_id_type_cd to halo;

grant select on halodb.vw_whodd_crt_jp_id_type_cd to halo;

grant select on halodb.vw_whodd_crt_jp_id_type_cd to interface_datamart;

grant update on halodb.vw_whodd_crt_jp_id_type_cd to halo;

