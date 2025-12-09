-- liquibase formatted sql
-- changeset HALODB:1764246581091 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_meddra_dict_xml_full.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_meddra_dict_xml_full.sql:null:6c82137b5d59d6e4cffa14a8f70ca6b9f5453e65:create

grant delete on halodb.vw_gom_meddra_dict_xml_full to halo;

grant insert on halodb.vw_gom_meddra_dict_xml_full to halo;

grant select on halodb.vw_gom_meddra_dict_xml_full to halo with grant option;

grant select on halodb.vw_gom_meddra_dict_xml_full to interface_datamart with grant option;

grant update on halodb.vw_gom_meddra_dict_xml_full to halo;

