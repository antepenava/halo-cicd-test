-- liquibase formatted sql
-- changeset HALODB:1764246587537 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_lk_adr_drug_characterisation.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_lk_adr_drug_characterisation.sql:null:00f4e7906fbc558f2a0432ca9a051afd0bd58648:create

grant delete on halodb.vw_lk_adr_drug_characterisation to halo;

grant insert on halodb.vw_lk_adr_drug_characterisation to halo;

grant select on halodb.vw_lk_adr_drug_characterisation to halo with grant option;

grant select on halodb.vw_lk_adr_drug_characterisation to interface_datamart with grant option;

grant update on halodb.vw_lk_adr_drug_characterisation to halo;

