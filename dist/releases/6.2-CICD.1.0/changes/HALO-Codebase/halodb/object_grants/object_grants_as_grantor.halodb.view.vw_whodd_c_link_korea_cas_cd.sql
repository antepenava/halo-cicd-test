-- liquibase formatted sql
-- changeset HALODB:1764246602046 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_whodd_c_link_korea_cas_cd.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_whodd_c_link_korea_cas_cd.sql:null:fc6b83cf4cbc2e08feb40a2ac96f85ebba2958fd:create

grant delete on halodb.vw_whodd_c_link_korea_cas_cd to halo;

grant insert on halodb.vw_whodd_c_link_korea_cas_cd to halo;

grant select on halodb.vw_whodd_c_link_korea_cas_cd to halo;

grant select on halodb.vw_whodd_c_link_korea_cas_cd to interface_datamart;

grant update on halodb.vw_whodd_c_link_korea_cas_cd to halo;

