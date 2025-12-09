-- liquibase formatted sql
-- changeset HALO:1764246563783 stripComments:false  logicalFilePath:HALO-Codebase\halo\type_specs\generic_short_type.sql
-- sqlcl_snapshot src/database/halo/type_specs/generic_short_type.sql:null:52c9b4df3fb47d9ac2790945db98b5879b75b2cc:create

create or replace type halo.generic_short_type as
    table of varchar2(60);
/

