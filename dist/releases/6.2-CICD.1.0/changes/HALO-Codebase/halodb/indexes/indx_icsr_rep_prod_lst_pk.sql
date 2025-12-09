-- liquibase formatted sql
-- changeset HALODB:1764329287020 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\indx_icsr_rep_prod_lst_pk.sql
-- sqlcl_snapshot src/database/halodb/indexes/indx_icsr_rep_prod_lst_pk.sql:null:f24090bae3c1a00d84f69f6a0046a7986a5a6be2:create

create index halodb.indx_icsr_rep_prod_lst_pk on
    halodb.icsr_rep_prod_event_lst (
        master_id,
        revision,
        prod_id,
        event_id,
        substance_group_name
    );

