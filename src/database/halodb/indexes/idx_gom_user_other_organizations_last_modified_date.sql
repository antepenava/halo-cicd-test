create index halodb.idx_gom_user_other_organizations_last_modified_date on
    halodb.gom_user_other_organizations (
        last_modified_date
    );


-- sqlcl_snapshot {"hash":"dffda594a7141af710ab25ccf0a7e43ea4275a10","type":"INDEX","name":"IDX_GOM_USER_OTHER_ORGANIZATIONS_LAST_MODIFIED_DATE","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_USER_OTHER_ORGANIZATIONS_LAST_MODIFIED_DATE</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_USER_OTHER_ORGANIZATIONS</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>LAST_MODIFIED_DATE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}