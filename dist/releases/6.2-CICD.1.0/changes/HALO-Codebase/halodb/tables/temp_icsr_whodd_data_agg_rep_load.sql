-- liquibase formatted sql
-- changeset HALODB:1764329718677 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\temp_icsr_whodd_data_agg_rep_load.sql
-- sqlcl_snapshot src/database/halodb/tables/temp_icsr_whodd_data_agg_rep_load.sql:null:7c9131ecb6eb59cea88f656ee75d2e847d92b193:create

create table halodb.temp_icsr_whodd_data_agg_rep_load (
    master_id        number,
    revision         number,
    entity_id        number,
    id               number,
    whodrug_code     varchar2(4000 char),
    whodrug_name     varchar2(4000 char),
    whodrug_type     varchar2(4000 char),
    whodrug_name_os  varchar2(4000 char),
    whodrug_name_cmd varchar2(4000 char),
    whodrug_name_int varchar2(4000 char),
    whodrug_name_nad varchar2(4000 char)
);

alter table halodb.temp_icsr_whodd_data_agg_rep_load
    add constraint pk_temp_icsr_whodd_data_agg_rep_load
        primary key ( master_id,
                      revision,
                      entity_id,
                      id )
            using index enable;

