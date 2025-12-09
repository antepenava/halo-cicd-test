-- liquibase formatted sql
-- changeset HALODB:1764329650113 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_e2bfda_b_4_k_20_fda_19_r.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_e2bfda_b_4_k_20_fda_19_r.sql:null:c30fa344923af706134889c50b0adfe3def6ae86:create

create table halodb.gom_e2bfda_b_4_k_20_fda_19_r (
    id                 number default halo.gom_e2bfda_b_4_k_20_fda_19_r_seq.nextval,
    product_id         number,
    master_id          number,
    revision           number,
    b_4_k_20_fda_19_1a varchar2(2 char),
    b_4_k_20_fda_19_1b number(6, 0),
    seq_num            number,
    last_modified_date timestamp(6) default current_timestamp,
    entity_id          number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
)
    parallel;

create unique index halodb.gom_e2bfda_b_4_k_20_fda_19_r on
    halodb.gom_e2bfda_b_4_k_20_fda_19_r (
        master_id,
        revision,
        id
    );

alter table halodb.gom_e2bfda_b_4_k_20_fda_19_r
    add constraint gom_e2bfda_b_4_k_20_fda_19_r
        primary key ( master_id,
                      revision,
                      id )
            using index halodb.gom_e2bfda_b_4_k_20_fda_19_r enable;

alter table halodb.gom_e2bfda_b_4_k_20_fda_19_r
    add constraint gom_e2bfda_b_4_k_20_fda_19_r_id_nn check ( id is not null ) enable;

alter table halodb.gom_e2bfda_b_4_k_20_fda_19_r
    add constraint gom_e2bfda_b_4_k_20_fda_19_r_master_id_nn check ( master_id is not null ) enable;

alter table halodb.gom_e2bfda_b_4_k_20_fda_19_r
    add constraint gom_e2bfda_b_4_k_20_fda_19_r_revision_nn check ( revision is not null ) enable;

