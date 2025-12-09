-- liquibase formatted sql
-- changeset HALODB:1764246588232 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_lk_mir_market_date_type.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_lk_mir_market_date_type.sql:null:21b6f533610da605bd61c8477693f59b0bd7622e:create

grant delete on halodb.vw_lk_mir_market_date_type to halo;

grant insert on halodb.vw_lk_mir_market_date_type to halo;

grant select on halodb.vw_lk_mir_market_date_type to halo with grant option;

grant select on halodb.vw_lk_mir_market_date_type to interface_datamart with grant option;

grant update on halodb.vw_lk_mir_market_date_type to halo;

