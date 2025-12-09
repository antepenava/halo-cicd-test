-- liquibase formatted sql
-- changeset HALODB:1764246599305 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mv_gom_page161_drug_codes.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mv_gom_page161_drug_codes.sql:null:04dfa7a5edb6132396da94ddc49217a2de1546fd:create

grant delete on halodb.vw_mv_gom_page161_drug_codes to halo;

grant insert on halodb.vw_mv_gom_page161_drug_codes to halo;

grant select on halodb.vw_mv_gom_page161_drug_codes to halo with grant option;

grant select on halodb.vw_mv_gom_page161_drug_codes to interface_datamart with grant option;

grant update on halodb.vw_mv_gom_page161_drug_codes to halo;

