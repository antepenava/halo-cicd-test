-- liquibase formatted sql
-- changeset HALODB:1764246575940 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_doc_temp.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_doc_temp.sql:null:977e3202fc39b842307f3dcb79ecc4fd7b563344:create

grant delete on halodb.vw_gom_doc_temp to halo;

grant insert on halodb.vw_gom_doc_temp to halo;

grant select on halodb.vw_gom_doc_temp to halo with grant option;

grant select on halodb.vw_gom_doc_temp to interface_datamart with grant option;

grant update on halodb.vw_gom_doc_temp to halo;

