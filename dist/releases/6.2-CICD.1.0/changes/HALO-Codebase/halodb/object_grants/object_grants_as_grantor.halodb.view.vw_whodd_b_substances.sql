-- liquibase formatted sql
-- changeset HALODB:1764246601693 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_whodd_b_substances.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_whodd_b_substances.sql:null:93f0152fc7c819bfabf92a8ac00e6d1f0e833648:create

grant delete on halodb.vw_whodd_b_substances to halo;

grant insert on halodb.vw_whodd_b_substances to halo;

grant select on halodb.vw_whodd_b_substances to halo with grant option;

grant select on halodb.vw_whodd_b_substances to interface_datamart with grant option;

grant update on halodb.vw_whodd_b_substances to halo;

