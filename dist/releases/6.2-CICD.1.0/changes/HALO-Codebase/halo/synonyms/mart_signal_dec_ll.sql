-- liquibase formatted sql
-- changeset HALO:1764328983986 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mart_signal_dec_ll.sql
-- sqlcl_snapshot src/database/halo/synonyms/mart_signal_dec_ll.sql:null:b37bcfbb56db56f1e26ad400bc6e1ab4e081b458:create

create or replace editionable synonym halo.mart_signal_dec_ll for halodb.vw_mart_signal_dec_ll;

