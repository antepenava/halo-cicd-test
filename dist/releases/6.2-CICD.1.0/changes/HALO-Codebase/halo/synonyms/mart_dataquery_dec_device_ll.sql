-- liquibase formatted sql
-- changeset HALO:1764328983554 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mart_dataquery_dec_device_ll.sql
-- sqlcl_snapshot src/database/halo/synonyms/mart_dataquery_dec_device_ll.sql:null:ed2390f71f3b98f46707e6c1a75753ede8e8c624:create

create or replace editionable synonym halo.mart_dataquery_dec_device_ll for halodb.vw_mart_dataquery_dec_device_ll;

