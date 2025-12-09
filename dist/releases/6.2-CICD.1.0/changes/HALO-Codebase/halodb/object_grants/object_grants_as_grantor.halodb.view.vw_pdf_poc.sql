-- liquibase formatted sql
-- changeset HALODB:1764246599505 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_pdf_poc.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_pdf_poc.sql:null:6d0f790666c45df45e168a40345b5db536ffc4d4:create

grant delete on halodb.vw_pdf_poc to halo;

grant insert on halodb.vw_pdf_poc to halo;

grant select on halodb.vw_pdf_poc to halo with grant option;

grant select on halodb.vw_pdf_poc to interface_datamart with grant option;

grant update on halodb.vw_pdf_poc to halo;

