-- liquibase formatted sql
-- changeset HALODB:1764329649795 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_e2bfda_b_4_k_20.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_e2bfda_b_4_k_20.sql:null:4532d594d736f9c6ffa5838375842756e822b36b:create

create table halodb.gom_e2bfda_b_4_k_20 (
    id                       number default halo.gom_e2bfda_b_4_k_20_seq.nextval,
    product_id               number,
    master_id                number,
    revision                 number,
    b_4_k_2_4_fda_1a         number(3, 0),
    b_4_k_2_4_fda_1b         number(8, 0),
    b_4_k_2_fda_5            number(1, 0),
    b_4_k_2_6_fda_1a         number(3, 0),
    b_4_k_2_6_fda_1b         number(8, 0),
    b_4_k_20_fda_1           varchar2(80 char),
    b_4_k_20_fda_2           varchar2(80 char),
    b_4_k_20_fda_3           varchar2(3 char),
    b_4_k_20_fda_4a          varchar2(100 char),
    b_4_k_20_fda_4b          varchar2(100 char),
    b_4_k_20_fda_4c          varchar2(35 char),
    b_4_k_20_fda_4d          varchar2(40 char),
    b_4_k_20_fda_4e          varchar2(2 char),
    b_4_k_20_fda_5           varchar2(30 char),
    b_4_k_20_fda_6           varchar2(30 char),
    b_4_k_20_fda_7           varchar2(30 char),
    b_4_k_20_fda_8           varchar2(50 char),
    b_4_k_20_fda_9a          number(3, 0),
    b_4_k_20_fda_9b          number(8, 0),
    b_4_k_20_fda_10a         number(3, 0),
    b_4_k_20_fda_10b         number(8, 0),
    b_4_k_20_fda_11a         number(5, 0),
    b_4_k_20_fda_11b         number(3, 0),
    b_4_k_20_fda_12          number(1, 0),
    b_4_k_20_fda_13a         number(3, 0),
    b_4_k_20_fda_13b         number(8, 0),
    b_4_k_20_fda_14_1a       number(1, 0),
    b_4_k_20_fda_14_1b       number(1, 0),
    b_4_k_20_fda_14_1c       number(1, 0),
    b_4_k_20_fda_14_1d       number(1, 0),
    b_4_k_20_fda_14_1e       number(1, 0),
    b_4_k_20_fda_14_1f       number(1, 0),
    b_4_k_20_fda_14_1g       number(1, 0),
    b_4_k_20_fda_14_1h       number(1, 0),
    b_4_k_20_fda_14_1i       varchar2(75 char),
    b_4_k_20_fda_15          number(1, 0),
    b_4_k_20_fda_17          number(1, 0),
    b_4_k_20_fda_18_1a       number(1, 0),
    b_4_k_20_fda_18_1b       number(1, 0),
    b_4_k_20_fda_18_1c       number(1, 0),
    b_4_k_20_fda_18_1d       number(1, 0),
    b_4_k_20_fda_19_1a       varchar2(2 char),
    b_4_k_20_fda_19_1b       number(6, 0),
    b_4_k_20_fda_20          varchar2(100 char),
    seq_num                  number,
    last_modified_date       timestamp(6) default current_timestamp,
    entity_id                number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    fda_exemption_number     varchar2(50 byte),
    b_4_k_20_fda_14_1i_local varchar2(75 char)
)
    parallel;

create unique index halodb.gom_e2bfda_b_4_k_20_pk on
    halodb.gom_e2bfda_b_4_k_20 (
        master_id,
        revision,
        id
    );

alter table halodb.gom_e2bfda_b_4_k_20
    add constraint gom_e2bfda_b_4_k_20_id_nn check ( id is not null ) enable;

alter table halodb.gom_e2bfda_b_4_k_20
    add constraint gom_e2bfda_b_4_k_20_master_id_nn check ( master_id is not null ) enable;

alter table halodb.gom_e2bfda_b_4_k_20
    add constraint gom_e2bfda_b_4_k_20_pk
        primary key ( master_id,
                      revision,
                      id )
            using index halodb.gom_e2bfda_b_4_k_20_pk enable;

alter table halodb.gom_e2bfda_b_4_k_20
    add constraint gom_e2bfda_b_4_k_20_revision_nn check ( revision is not null ) enable;

