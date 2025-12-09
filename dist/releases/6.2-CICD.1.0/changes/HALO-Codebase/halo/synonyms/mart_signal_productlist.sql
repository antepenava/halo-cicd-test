-- liquibase formatted sql
-- changeset HALO:1764328984083 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mart_signal_productlist.sql
-- sqlcl_snapshot src/database/halo/synonyms/mart_signal_productlist.sql:null:f8d316290183fe390f76e9e2763919b1e963f4c3:create

create or replace editionable synonym halo.mart_signal_productlist for halodb.vw_mart_signal_productlist;

