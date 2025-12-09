-- liquibase formatted sql
-- changeset HALODB:1764246589977 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mart_dataquery_dec_drug_frequencies.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mart_dataquery_dec_drug_frequencies.sql:null:dfc93a7438d5c54328a730c700b1e3d50c8c0749:create

grant delete on halodb.vw_mart_dataquery_dec_drug_frequencies to halo;

grant insert on halodb.vw_mart_dataquery_dec_drug_frequencies to halo;

grant select on halodb.vw_mart_dataquery_dec_drug_frequencies to halo with grant option;

grant select on halodb.vw_mart_dataquery_dec_drug_frequencies to interface_datamart with grant option;

grant update on halodb.vw_mart_dataquery_dec_drug_frequencies to halo;

