-- liquibase formatted sql
-- changeset HALODB:1764246599471 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_openfda_json.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_openfda_json.sql:null:a779083422ef55ef815bb0df42c684f64031b2b7:create

grant delete on halodb.vw_openfda_json to halo;

grant insert on halodb.vw_openfda_json to halo;

grant select on halodb.vw_openfda_json to halo with grant option;

grant select on halodb.vw_openfda_json to interface_datamart with grant option;

grant update on halodb.vw_openfda_json to halo;

