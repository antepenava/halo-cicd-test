-- liquibase formatted sql
-- changeset HALO:1764328981618 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\icsr_rep_prod_event_lst.sql
-- sqlcl_snapshot src/database/halo/synonyms/icsr_rep_prod_event_lst.sql:null:97dd47eac6f30fafacfbec82c003a2b31b627c5c:create

create or replace editionable synonym halo.icsr_rep_prod_event_lst for halodb.vw_icsr_rep_prod_event_lst;

