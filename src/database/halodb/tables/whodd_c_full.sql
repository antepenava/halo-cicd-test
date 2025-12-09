create table halodb.whodd_c_full (
    drug_code                      varchar2(50 char),
    med_id                         varchar2(1500 char),
    drug_record_num                varchar2(50 char),
    seq_num1                       varchar2(5 char),
    seq_num2                       varchar2(5 char),
    seq_num3                       varchar2(20 char),
    seq_num4                       varchar2(20 char),
    generic                        varchar2(1 char),
    drug_name                      varchar2(1500 char),
    preferred_name                 varchar2(1500 char),
    pharm_form                     varchar2(2000 char),
    name_specifier                 varchar2(50 char),
    marketing_auth_num             varchar2(1500 char),
    marketing_auth_date            varchar2(1500 char),
    marketing_auth_withdrawal_date varchar2(1500 char),
    countries                      varchar2(1500 char),
    company                        varchar2(1500 char),
    mah                            varchar2(4000 char),
    reference_code                 varchar2(5 char),
    source_country                 varchar2(5 char),
    reference_year                 varchar2(5 char),
    product_type                   varchar2(5 char),
    product_group                  varchar2(5 char),
    create_date                    varchar2(8 char),
    date_changed                   varchar2(8 char),
    language_code                  varchar2(5 char),
    ingredient_names               varchar2(4000 char),
    atc_names                      varchar2(1500 char),
    strength_text                  varchar2(1500 char),
    last_modified_date             timestamp(6),
    entity_id                      number,
    count_ing                      number,
    ingredient_tokens              varchar2(1500 char),
    kr_mpid                        varchar2(1500 char),
    kr_substance_code              varchar2(1500 char),
    cas_number                     varchar2(1500 char),
    count_products                 number,
    country_tokens                 varchar2(500 char),
    admin_routes                   varchar2(2000 char),
    idf_codes                      varchar2(500 char),
    drug_code_l2                   varchar2(500 char) generated always as ( drug_record_num
                                                          || ' ' || seq_num1 ) virtual,
    drug_code_l3                   varchar2(500 char) generated always as ( drug_record_num
                                                          || ' '
                                                          || seq_num1
                                                          || ' ' || seq_num2 ) virtual,
    drug_code_l4                   varchar2(500 char) generated always as (
        case
            when nvl(seq_num3, '*') <> '*' then
                drug_record_num
                || ' '
                || seq_num1
                || ' '
                || seq_num2
                || ' '
                || seq_num3
        end
    ) virtual,
    drug_code_l5                   varchar2(500 char) generated always as (
        case
            when ( nvl(seq_num3, '*') <> '*'
                   and nvl(seq_num4, '*') <> '*' ) then
                drug_record_num
                || ' '
                || seq_num1
                || ' '
                || seq_num2
                || ' '
                || seq_num3
                || ' '
                || seq_num4
        end
    ) virtual,
    pharm_form_tokens              varchar2(500 char),
    strength                       varchar2(2000 char),
    ings                           varchar2(4000 char),
    ings_str                       varchar2(4000 char),
    ings_phf                       varchar2(4000 char),
    ings_str_phf                   varchar2(4000 char),
    str_only                       varchar2(4000 char),
    whodd_c_full_id                number default halo.seq_whodd_c_full_pk.nextval not null enable,
    parent_whodd_c_full_id         number,
    whodd_c_version_id             number not null enable,
    row_hash                       number(10, 0),
    drug_code_lowest               varchar2(104 char) generated always as (
        case
            when nvl(drug_record_num, '*') <> '*' then
                nvl(drug_record_num, '*')
                || ' '
                ||
                case
                    when ( nvl(seq_num1, '*') <> '*' ) then
                            ( nvl(seq_num1, '*')
                              || ' ' ||
                              case
                                  when ( nvl(seq_num2, '*') <> '*' ) then
                                        ( nvl(seq_num2, '*')
                                          || ' ' ||
                                          case
                                              when ( nvl(seq_num3, '*') <> '*' ) then
                                                    ( nvl(seq_num3, '*')
                                                      || ' ' ||
                                                      case
                                                          when ( nvl(seq_num4, '*') <> '*' ) then
                                                                nvl(seq_num4, '*')
                                                      end
                                                    )
                                          end
                                        )
                              end
                            )
                end
        end
    ) virtual,
    drug_code_search               varchar2(400 byte) generated always as ( replace(
        case
            when nvl(drug_record_num, '*') <> '*' then
                nvl(drug_record_num, '*')
                ||
                case
                    when(nvl(seq_num1, '*') <> '*') then
                            (nvl(seq_num1, '*') ||
                             case
                                 when(nvl(seq_num2, '*') <> '*') then
                                        (nvl(seq_num2, '*') ||
                                         case
                                             when(nvl(seq_num3, '*') <> '*') then
                                                    (nvl(seq_num3, '*') ||
                                                     case
                                                         when(nvl(seq_num4, '*') <> '*') then
                                                                nvl(seq_num4, '*')
                                                     end
                                                    )
                                         end
                                        )
                             end
                            )
                end
        end,
        '*',
        '') ) virtual
);


-- sqlcl_snapshot {"hash":"6f13caea68de1401aa9f6fd0e264a11550a519ab","type":"TABLE","name":"WHODD_C_FULL","schemaName":"HALODB","sxml":"\n  <TABLE xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>WHODD_C_FULL</NAME>\n   <RELATIONAL_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DRUG_CODE</NAME>\n            <DATATYPE>VARCHAR2</DATATYPE>\n            <LENGTH>50</LENGTH>\n            <CHAR_SEMANTICS></CHAR_SEMANTICS>\n            <COLLATE_NAME>USING_NLS_COMP</COLLATE_NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>MED_ID</NAME>\n            <DATATYPE>VARCHAR2</DATATYPE>\n            <LENGTH>1500</LENGTH>\n            <CHAR_SEMANTICS></CHAR_SEMANTICS>\n            <COLLATE_NAME>USING_NLS_COMP</COLLATE_NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>DRUG_RECORD_NUM</NAME>\n            <DATATYPE>VARCHAR2</DATATYPE>\n            <LENGTH>50</LENGTH>\n            <CHAR_SEMANTICS></CHAR_SEMANTICS>\n            <COLLATE_NAME>USING_NLS_COMP</COLLATE_NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>SEQ_NUM1</NAME>\n            <DATATYPE>VARCHAR2</DATATYPE>\n            <LENGTH>5</LENGTH>\n            <CHAR_SEMANTICS></CHAR_SEMANTICS>\n            <COLLATE_NAME>USING_NLS_COMP</COLLATE_NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>SEQ_NUM2</NAME>\n            <DATATYPE>VARCHAR2</DATATYPE>\n            <LENGTH>5</LENGTH>\n            <CHAR_SEMANTICS></CHAR_SEMANTICS>\n            <COLLATE_NAME>USING_NLS_COMP</COLLATE_NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>SEQ_NUM3</NAME>\n            <DATATYPE>VARCHAR2</DATATYPE>\n            <LENGTH>20</LENGTH>\n            <CHAR_SEMANTICS></CHAR_SEMANTICS>\n            <COLLATE_NAME>USING_NLS_COMP</COLLATE_NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>SEQ_NUM4</NAME>\n            <DATATYPE>VARCHAR2</DATATYPE>\n            <LENGTH>20</LENGTH>\n            <CHAR_SEMANTICS></CHAR_SEMANTICS>\n            <COLLATE_NAME>USING_NLS_COMP</COLLATE_NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>GENERIC</NAME>\n            <DATATYPE>VARCHAR2</DATATYPE>\n            <LENGTH>1</LENGTH>\n            <CHAR_SEMANTICS></CHAR_SEMANTICS>\n            <COLLATE_NAME>USING_NLS_COMP</COLLATE_NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>DRUG_NAME</NAME>\n            <DATATYPE>VARCHAR2</DATATYPE>\n            <LENGTH>1500</LENGTH>\n            <CHAR_SEMANTICS></CHAR_SEMANTICS>\n            <COLLATE_NAME>USING_NLS_COMP</COLLATE_NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>PREFERRED_NAME</NAME>\n            <DATATYPE>VARCHAR2</DATATYPE>\n            <LENGTH>1500</LENGTH>\n            <CHAR_SEMANTICS></CHAR_SEMANTICS>\n            <COLLATE_NAME>USING_NLS_COMP</COLLATE_NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>PHARM_FORM</NAME>\n            <DATATYPE>VARCHAR2</DATATYPE>\n            <LENGTH>2000</LENGTH>\n            <CHAR_SEMANTICS></CHAR_SEMANTICS>\n            <COLLATE_NAME>USING_NLS_COMP</COLLATE_NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>NAME_SPECIFIER</NAME>\n            <DATATYPE>VARCHAR2</DATATYPE>\n            <LENGTH>50</LENGTH>\n            <CHAR_SEMANTICS></CHAR_SEMANTICS>\n            <COLLATE_NAME>USING_NLS_COMP</COLLATE_NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>MARKETING_AUTH_NUM</NAME>\n            <DATATYPE>VARCHAR2</DATATYPE>\n            <LENGTH>1500</LENGTH>\n            <CHAR_SEMANTICS></CHAR_SEMANTICS>\n            <COLLATE_NAME>USING_NLS_COMP</COLLATE_NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>MARKETING_AUTH_DATE</NAME>\n            <DATATYPE>VARCHAR2</DATATYPE>\n            <LENGTH>1500</LENGTH>\n            <CHAR_SEMANTICS></CHAR_SEMANTICS>\n            <COLLATE_NAME>USING_NLS_COMP</COLLATE_NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>MARKETING_AUTH_WITHDRAWAL_DATE</NAME>\n            <DATATYPE>VARCHAR2</DATATYPE>\n            <LENGTH>1500</LENGTH>\n            <CHAR_SEMANTICS></CHAR_SEMANTICS>\n            <COLLATE_NAME>USING_NLS_COMP</COLLATE_NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>COUNTRIES</NAME>\n            <DATATYPE>VARCHAR2</DATATYPE>\n            <LENGTH>1500</LENGTH>\n            <CHAR_SEMANTICS></CHAR_SEMANTICS>\n            <COLLATE_NAME>USING_NLS_COMP</COLLATE_NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>COMPANY</NAME>\n            <DATATYPE>VARCHAR2</DATATYPE>\n            <LENGTH>1500</LENGTH>\n            <CHAR_SEMANTICS></CHAR_SEMANTICS>\n            <COLLATE_NAME>USING_NLS_COMP</COLLATE_NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>MAH</NAME>\n            <DATATYPE>VARCHAR2</DATATYPE>\n            <LENGTH>4000</LENGTH>\n            <CHAR_SEMANTICS></CHAR_SEMANTICS>\n            <COLLATE_NAME>USING_NLS_COMP</COLLATE_NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>REFERENCE_CODE</NAME>\n            <DATATYPE>VARCHAR2</DATATYPE>\n            <LENGTH>5</LENGTH>\n            <CHAR_SEMANTICS></CHAR_SEMANTICS>\n            <COLLATE_NAME>USING_NLS_COMP</COLLATE_NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>SOURCE_COUNTRY</NAME>\n            <DATATYPE>VARCHAR2</DATATYPE>\n            <LENGTH>5</LENGTH>\n            <CHAR_SEMANTICS></CHAR_SEMANTICS>\n            <COLLATE_NAME>USING_NLS_COMP</COLLATE_NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>REFERENCE_YEAR</NAME>\n            <DATATYPE>VARCHAR2</DATATYPE>\n            <LENGTH>5</LENGTH>\n            <CHAR_SEMANTICS></CHAR_SEMANTICS>\n            <COLLATE_NAME>USING_NLS_COMP</COLLATE_NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>PRODUCT_TYPE</NAME>\n            <DATATYPE>VARCHAR2</DATATYPE>\n            <LENGTH>5</LENGTH>\n            <CHAR_SEMANTICS></CHAR_SEMANTICS>\n            <COLLATE_NAME>USING_NLS_COMP</COLLATE_NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>PRODUCT_GROUP</NAME>\n            <DATATYPE>VARCHAR2</DATATYPE>\n            <LENGTH>5</LENGTH>\n            <CHAR_SEMANTICS></CHAR_SEMANTICS>\n            <COLLATE_NAME>USING_NLS_COMP</COLLATE_NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>CREATE_DATE</NAME>\n            <DATATYPE>VARCHAR2</DATATYPE>\n            <LENGTH>8</LENGTH>\n            <CHAR_SEMANTICS></CHAR_SEMANTICS>\n            <COLLATE_NAME>USING_NLS_COMP</COLLATE_NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>DATE_CHANGED</NAME>\n            <DATATYPE>VARCHAR2</DATATYPE>\n            <LENGTH>8</LENGTH>\n            <CHAR_SEMANTICS></CHAR_SEMANTICS>\n            <COLLATE_NAME>USING_NLS_COMP</COLLATE_NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>LANGUAGE_CODE</NAME>\n            <DATATYPE>VARCHAR2</DATATYPE>\n            <LENGTH>5</LENGTH>\n            <CHAR_SEMANTICS></CHAR_SEMANTICS>\n            <COLLATE_NAME>USING_NLS_COMP</COLLATE_NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>INGREDIENT_NAMES</NAME>\n            <DATATYPE>VARCHAR2</DATATYPE>\n            <LENGTH>4000</LENGTH>\n            <CHAR_SEMANTICS></CHAR_SEMANTICS>\n            <COLLATE_NAME>USING_NLS_COMP</COLLATE_NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ATC_NAMES</NAME>\n            <DATATYPE>VARCHAR2</DATATYPE>\n            <LENGTH>1500</LENGTH>\n            <CHAR_SEMANTICS></CHAR_SEMANTICS>\n            <COLLATE_NAME>USING_NLS_COMP</COLLATE_NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>STRENGTH_TEXT</NAME>\n            <DATATYPE>VARCHAR2</DATATYPE>\n            <LENGTH>1500</LENGTH>\n            <CHAR_SEMANTICS></CHAR_SEMANTICS>\n            <COLLATE_NAME>USING_NLS_COMP</COLLATE_NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>LAST_MODIFIED_DATE</NAME>\n            <DATATYPE>TIMESTAMP</DATATYPE>\n            <SCALE>6</SCALE>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n            <DATATYPE>NUMBER</DATATYPE>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>COUNT_ING</NAME>\n            <DATATYPE>NUMBER</DATATYPE>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>INGREDIENT_TOKENS</NAME>\n            <DATATYPE>VARCHAR2</DATATYPE>\n            <LENGTH>1500</LENGTH>\n            <CHAR_SEMANTICS></CHAR_SEMANTICS>\n            <COLLATE_NAME>USING_NLS_COMP</COLLATE_NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>KR_MPID</NAME>\n            <DATATYPE>VARCHAR2</DATATYPE>\n            <LENGTH>1500</LENGTH>\n            <CHAR_SEMANTICS></CHAR_SEMANTICS>\n            <COLLATE_NAME>USING_NLS_COMP</COLLATE_NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>KR_SUBSTANCE_CODE</NAME>\n            <DATATYPE>VARCHAR2</DATATYPE>\n            <LENGTH>1500</LENGTH>\n            <CHAR_SEMANTICS></CHAR_SEMANTICS>\n            <COLLATE_NAME>USING_NLS_COMP</COLLATE_NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>CAS_NUMBER</NAME>\n            <DATATYPE>VARCHAR2</DATATYPE>\n            <LENGTH>1500</LENGTH>\n            <CHAR_SEMANTICS></CHAR_SEMANTICS>\n            <COLLATE_NAME>USING_NLS_COMP</COLLATE_NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>COUNT_PRODUCTS</NAME>\n            <DATATYPE>NUMBER</DATATYPE>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>COUNTRY_TOKENS</NAME>\n            <DATATYPE>VARCHAR2</DATATYPE>\n            <LENGTH>500</LENGTH>\n            <CHAR_SEMANTICS></CHAR_SEMANTICS>\n            <COLLATE_NAME>USING_NLS_COMP</COLLATE_NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ADMIN_ROUTES</NAME>\n            <DATATYPE>VARCHAR2</DATATYPE>\n            <LENGTH>2000</LENGTH>\n            <CHAR_SEMANTICS></CHAR_SEMANTICS>\n            <COLLATE_NAME>USING_NLS_COMP</COLLATE_NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>IDF_CODES</NAME>\n            <DATATYPE>VARCHAR2</DATATYPE>\n            <LENGTH>500</LENGTH>\n            <CHAR_SEMANTICS></CHAR_SEMANTICS>\n            <COLLATE_NAME>USING_NLS_COMP</COLLATE_NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>DRUG_CODE_L2</NAME>\n            <DATATYPE>VARCHAR2</DATATYPE>\n            <LENGTH>500</LENGTH>\n            <CHAR_SEMANTICS></CHAR_SEMANTICS>\n            <COLLATE_NAME>USING_NLS_COMP</COLLATE_NAME>\n            <VIRTUAL>\"DRUG_RECORD_NUM\"||' '||\"SEQ_NUM1\"</VIRTUAL>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>DRUG_CODE_L3</NAME>\n            <DATATYPE>VARCHAR2</DATATYPE>\n            <LENGTH>500</LENGTH>\n            <CHAR_SEMANTICS></CHAR_SEMANTICS>\n            <COLLATE_NAME>USING_NLS_COMP</COLLATE_NAME>\n            <VIRTUAL>\"DRUG_RECORD_NUM\"||' '||\"SEQ_NUM1\"||' '||\"SEQ_NUM2\"</VIRTUAL>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>DRUG_CODE_L4</NAME>\n            <DATATYPE>VARCHAR2</DATATYPE>\n            <LENGTH>500</LENGTH>\n            <CHAR_SEMANTICS></CHAR_SEMANTICS>\n            <COLLATE_NAME>USING_NLS_COMP</COLLATE_NAME>\n            <VIRTUAL>CASE  WHEN NVL(\"SEQ_NUM3\",'*')&#60;>'*' THEN \"DRUG_RECORD_NUM\"||' '||\"SEQ_NUM1\"||' '||\"SEQ_NUM2\"||' '||\"SEQ_NUM3\" END</VIRTUAL>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>DRUG_CODE_L5</NAME>\n            <DATATYPE>VARCHAR2</DATATYPE>\n            <LENGTH>500</LENGTH>\n            <CHAR_SEMANTICS></CHAR_SEMANTICS>\n            <COLLATE_NAME>USING_NLS_COMP</COLLATE_NAME>\n            <VIRTUAL>CASE  WHEN (NVL(\"SEQ_NUM3\",'*')&#60;>'*' AND NVL(\"SEQ_NUM4\",'*')&#60;>'*') THEN \"DRUG_RECORD_NUM\"||' '||\"SEQ_NUM1\"||' '||\"SEQ_NUM2\"||' '||\"SEQ_NUM3\"||' '||\"SEQ_NUM4\" END</VIRTUAL>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>PHARM_FORM_TOKENS</NAME>\n            <DATATYPE>VARCHAR2</DATATYPE>\n            <LENGTH>500</LENGTH>\n            <CHAR_SEMANTICS></CHAR_SEMANTICS>\n            <COLLATE_NAME>USING_NLS_COMP</COLLATE_NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>STRENGTH</NAME>\n            <DATATYPE>VARCHAR2</DATATYPE>\n            <LENGTH>2000</LENGTH>\n            <CHAR_SEMANTICS></CHAR_SEMANTICS>\n            <COLLATE_NAME>USING_NLS_COMP</COLLATE_NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>INGS</NAME>\n            <DATATYPE>VARCHAR2</DATATYPE>\n            <LENGTH>4000</LENGTH>\n            <CHAR_SEMANTICS></CHAR_SEMANTICS>\n            <COLLATE_NAME>USING_NLS_COMP</COLLATE_NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>INGS_STR</NAME>\n            <DATATYPE>VARCHAR2</DATATYPE>\n            <LENGTH>4000</LENGTH>\n            <CHAR_SEMANTICS></CHAR_SEMANTICS>\n            <COLLATE_NAME>USING_NLS_COMP</COLLATE_NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>INGS_PHF</NAME>\n            <DATATYPE>VARCHAR2</DATATYPE>\n            <LENGTH>4000</LENGTH>\n            <CHAR_SEMANTICS></CHAR_SEMANTICS>\n            <COLLATE_NAME>USING_NLS_COMP</COLLATE_NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>INGS_STR_PHF</NAME>\n            <DATATYPE>VARCHAR2</DATATYPE>\n            <LENGTH>4000</LENGTH>\n            <CHAR_SEMANTICS></CHAR_SEMANTICS>\n            <COLLATE_NAME>USING_NLS_COMP</COLLATE_NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>STR_ONLY</NAME>\n            <DATATYPE>VARCHAR2</DATATYPE>\n            <LENGTH>4000</LENGTH>\n            <CHAR_SEMANTICS></CHAR_SEMANTICS>\n            <COLLATE_NAME>USING_NLS_COMP</COLLATE_NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>WHODD_C_FULL_ID</NAME>\n            <DATATYPE>NUMBER</DATATYPE>\n            <DEFAULT>HALO.SEQ_WHODD_C_FULL_PK.nextVal</DEFAULT>\n            <NOT_NULL></NOT_NULL>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>PARENT_WHODD_C_FULL_ID</NAME>\n            <DATATYPE>NUMBER</DATATYPE>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>WHODD_C_VERSION_ID</NAME>\n            <DATATYPE>NUMBER</DATATYPE>\n            <NOT_NULL></NOT_NULL>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ROW_HASH</NAME>\n            <DATATYPE>NUMBER</DATATYPE>\n            <PRECISION>10</PRECISION>\n            <SCALE>0</SCALE>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>DRUG_CODE_LOWEST</NAME>\n            <DATATYPE>VARCHAR2</DATATYPE>\n            <LENGTH>104</LENGTH>\n            <CHAR_SEMANTICS></CHAR_SEMANTICS>\n            <COLLATE_NAME>USING_NLS_COMP</COLLATE_NAME>\n            <VIRTUAL>CASE  WHEN NVL(\"DRUG_RECORD_NUM\",'*')&#60;>'*' THEN NVL(\"DRUG_RECORD_NUM\",'*')||' '||CASE  WHEN (NVL(\"SEQ_NUM1\",'*')&#60;>'*') THEN (NVL(\"SEQ_NUM1\",'*')||' '||CASE  WHEN (NVL(\"SEQ_NUM2\",'*')&#60;>'*') THEN (NVL(\"SEQ_NUM2\",'*')||' '||CASE  WHEN (NVL(\"SEQ_NUM3\",'*')&#60;>'*') THEN (NVL(\"SEQ_NUM3\",'*')||' '||CASE  WHEN (NVL(\"SEQ_NUM4\",'*')&#60;>'*') THEN NVL(\"SEQ_NUM4\",'*') END ) END ) END ) END  END</VIRTUAL>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>DRUG_CODE_SEARCH</NAME>\n            <DATATYPE>VARCHAR2</DATATYPE>\n            <LENGTH>400</LENGTH>\n            <COLLATE_NAME>USING_NLS_COMP</COLLATE_NAME>\n            <VIRTUAL>REPLACE(CASE  WHEN NVL(\"DRUG_RECORD_NUM\",'*')&#60;>'*' THEN NVL(\"DRUG_RECORD_NUM\",'*')||CASE  WHEN (NVL(\"SEQ_NUM1\",'*')&#60;>'*') THEN (NVL(\"SEQ_NUM1\",'*')||CASE  WHEN (NVL(\"SEQ_NUM2\",'*')&#60;>'*') THEN (NVL(\"SEQ_NUM2\",'*')||CASE  WHEN (NVL(\"SEQ_NUM3\",'*')&#60;>'*') THEN (NVL(\"SEQ_NUM3\",'*')||CASE  WHEN (NVL(\"SEQ_NUM4\",'*')&#60;>'*') THEN NVL(\"SEQ_NUM4\",'*') END ) END ) END ) END  END ,'*','')</VIRTUAL>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n      <DEFAULT_COLLATION>USING_NLS_COMP</DEFAULT_COLLATION>\n      <PHYSICAL_PROPERTIES>\n         <HEAP_TABLE></HEAP_TABLE>\n      </PHYSICAL_PROPERTIES>\n   </RELATIONAL_TABLE>\n</TABLE>"}