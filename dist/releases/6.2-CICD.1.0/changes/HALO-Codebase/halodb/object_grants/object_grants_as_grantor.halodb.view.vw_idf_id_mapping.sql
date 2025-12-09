-- liquibase formatted sql
-- changeset HALODB:1764246587081 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_idf_id_mapping.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_idf_id_mapping.sql:null:d871fe840a70d359f4967ee99136db662254bcfe:create

grant delete on halodb.vw_idf_id_mapping to halo;

grant insert on halodb.vw_idf_id_mapping to halo;

grant select on halodb.vw_idf_id_mapping to halo with grant option;

grant select on halodb.vw_idf_id_mapping to interface_datamart with grant option;

grant update on halodb.vw_idf_id_mapping to halo;

