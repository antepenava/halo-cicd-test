-- liquibase formatted sql
-- changeset HALODB:1764329648038 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_dev_mfr_inv_code_choice.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_dev_mfr_inv_code_choice.sql:null:92cdefd8097e56b0888b12e92806626f2b49f3eb:create

create table halodb.gom_dev_mfr_inv_code_choice (
    gom_dev_mfr_inv_code_choice_id number default halo.seq_gom_dev_mfr_inv_code_choice_pk.nextval not null enable,
    gom_dev_mfr_inv_id             number not null enable,
    code_choice_value              varchar2(8 char),
    code_choice_type_id            number not null enable,
    seq_significance               number,
    last_modified_date             timestamp(6) default current_timestamp not null enable,
    entity_id                      number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
);

create unique index halodb.idx_gom_dev_mfr_inv_code_choice_pk on
    halodb.gom_dev_mfr_inv_code_choice (
        gom_dev_mfr_inv_code_choice_id
    );

alter table halodb.gom_dev_mfr_inv_code_choice
    add constraint pk_gom_dev_mfr_inv_code_choice
        primary key ( gom_dev_mfr_inv_code_choice_id )
            using index halodb.idx_gom_dev_mfr_inv_code_choice_pk enable;

