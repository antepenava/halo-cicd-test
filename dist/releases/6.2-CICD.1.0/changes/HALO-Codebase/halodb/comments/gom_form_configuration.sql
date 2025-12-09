-- liquibase formatted sql
-- changeset halodb:1764246564597 stripComments:false  logicalFilePath:HALO-Codebase\halodb\comments\gom_form_configuration.sql
-- sqlcl_snapshot src/database/halodb/comments/gom_form_configuration.sql:null:32361cbb1edf36f8ed2a45db8a523eb381011b64:create

comment on column halodb.gom_form_configuration.coordinates is
    'This fields is used to configure x0,y0,x1,y1 cordinates ';

comment on column halodb.gom_form_configuration.dataelement is
    'This column belongs to configure data element name';

comment on column halodb.gom_form_configuration.end_with is
    'This column is used for configure any data element end with and we can have multiple end with whcih we will be seperated by pipe |'
    ;

comment on column halodb.gom_form_configuration.height is
    'This field is to configure height';

comment on column halodb.gom_form_configuration.ich_field is
    'This column is used to configure ICH field in HALO such as D_1 (patient initials)';

comment on column halodb.gom_form_configuration.logic is
    'This column is used to configure Business logic';

comment on column halodb.gom_form_configuration.parent_ich_field is
    'This column is used to configure data elment field belongs such as PARRENT_D Iparrent of D_1 dataelement field';

comment on column halodb.gom_form_configuration.start_with is
    'This column is used for configure any data element start with and we can have multiple start with whcih will be  seperated by pipe |'
    ;

comment on column halodb.gom_form_configuration.transformation is
    'This is used for get the result by which method such as pdfquery, tablua, textractml';

comment on column halodb.gom_form_configuration.width is
    'This field is iused for width';

