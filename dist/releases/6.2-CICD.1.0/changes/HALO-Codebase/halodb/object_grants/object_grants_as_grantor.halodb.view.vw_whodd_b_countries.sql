-- liquibase formatted sql
-- changeset HALODB:1764246601144 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_whodd_b_countries.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_whodd_b_countries.sql:null:171d72225bf90c451842660cd2156b3229cea488:create

grant delete on halodb.vw_whodd_b_countries to halo;

grant insert on halodb.vw_whodd_b_countries to halo;

grant select on halodb.vw_whodd_b_countries to halo with grant option;

grant select on halodb.vw_whodd_b_countries to interface_datamart with grant option;

grant update on halodb.vw_whodd_b_countries to halo;

