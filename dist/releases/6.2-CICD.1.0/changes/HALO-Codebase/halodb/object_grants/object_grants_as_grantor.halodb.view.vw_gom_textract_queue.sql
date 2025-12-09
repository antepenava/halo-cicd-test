-- liquibase formatted sql
-- changeset HALODB:1764246584064 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_textract_queue.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_textract_queue.sql:null:5558e63b3254d2f79dd2531ad9357a0d1f71ca2b:create

grant delete on halodb.vw_gom_textract_queue to halo;

grant insert on halodb.vw_gom_textract_queue to halo;

grant select on halodb.vw_gom_textract_queue to halo with grant option;

grant select on halodb.vw_gom_textract_queue to interface_datamart with grant option;

grant update on halodb.vw_gom_textract_queue to halo;

