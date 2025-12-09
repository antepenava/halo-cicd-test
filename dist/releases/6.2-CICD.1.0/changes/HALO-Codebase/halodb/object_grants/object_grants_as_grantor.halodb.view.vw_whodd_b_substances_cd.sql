-- liquibase formatted sql
-- changeset HALODB:1764246601723 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_whodd_b_substances_cd.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_whodd_b_substances_cd.sql:null:76a384f6bdf712d7d81430d630304d421f05ccfd:create

grant delete on halodb.vw_whodd_b_substances_cd to halo;

grant insert on halodb.vw_whodd_b_substances_cd to halo;

grant select on halodb.vw_whodd_b_substances_cd to halo;

grant select on halodb.vw_whodd_b_substances_cd to interface_datamart;

grant update on halodb.vw_whodd_b_substances_cd to halo;

