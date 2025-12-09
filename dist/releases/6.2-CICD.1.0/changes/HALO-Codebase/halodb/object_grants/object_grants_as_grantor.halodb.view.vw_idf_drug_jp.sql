-- liquibase formatted sql
-- changeset HALODB:1764246587005 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_idf_drug_jp.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_idf_drug_jp.sql:null:be38b66d79defecb493382448acd834ee29cb1cc:create

grant delete on halodb.vw_idf_drug_jp to halo;

grant insert on halodb.vw_idf_drug_jp to halo;

grant select on halodb.vw_idf_drug_jp to halo with grant option;

grant select on halodb.vw_idf_drug_jp to interface_datamart with grant option;

grant update on halodb.vw_idf_drug_jp to halo;

