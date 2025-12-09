-- liquibase formatted sql
-- changeset HALO:1764328981553 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\icsr_event_product_line.sql
-- sqlcl_snapshot src/database/halo/synonyms/icsr_event_product_line.sql:null:d166938b41c37ca283d535eb96425e8b41edefb9:create

create or replace editionable synonym halo.icsr_event_product_line for halodb.vw_icsr_event_product_line;

