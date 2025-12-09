-- liquibase formatted sql
-- changeset HALO:1764328983807 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mart_dataquery_dec_ll.sql
-- sqlcl_snapshot src/database/halo/synonyms/mart_dataquery_dec_ll.sql:null:07ffcb64e6686e3a5f22d626333c14332992d663:create

create or replace editionable synonym halo.mart_dataquery_dec_ll for halodb.vw_mart_dataquery_dec_ll;

