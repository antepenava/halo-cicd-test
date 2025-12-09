-- liquibase formatted sql
-- changeset HALO:1764246454909 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\generate_inserts.sql
-- sqlcl_snapshot src/database/halo/procedures/generate_inserts.sql:null:6bb35ad33c6777dd72f43b22916d630954094685:create

create or replace procedure halo.generate_inserts (
    p_master_id number,
    p_codes     clob
) is

    cursor c1 is
    select
        regexp_substr(p_codes,
                      '[^'
                      || chr(10)
                      || ']+',
                      1,
                      level) as who_code
    from
        dual
    connect by
        regexp_substr(p_codes,
                      '[^'
                      || chr(10)
                      || ']+',
                      1,
                      level) is not null;

    rec c1%rowtype;
begin
    open c1;
    loop
        fetch c1 into rec;
        exit when c1%notfound;
        dbms_output.put_line('INSERT INTO HALO.GOM_COLLECTION_X_PRD ('
                             || 'GOM_COLLECTION_X_PRD_ID, MASTER_ID, REVISION, MEMBER_COLLECTION_MASTER_ID, '
                             || 'WHO_DRUG_CODE, ATC_CODE, SELECTION_TYPE, PATH, CATEGORY, SCOPE, WEIGHT, LAST_MODIFIED_DATE) '
                             || 'VALUES (HALO.SEQ_GOM_COLLECTION_X_PRD_PK.NEXTVAL, '
                             || p_master_id
                             || ', 1, NULL, '''
                             || rec.who_code || ''', NULL, ''I'', NULL, NULL, NULL, NULL, NULL);');

    end loop;

    close c1;
end;
/

