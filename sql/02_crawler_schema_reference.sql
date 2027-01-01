-- Replace example bucket with your own.
CREATE EXTERNAL TABLE `info50954_glue.ecommerce`(
  `order_id` string,
  `order_date` string,
  `product_category` string,
  `customer_region` string,
  `unit_price` double,
  `quantity` bigint,
  `total_order_value` double,
  `fulfilment_status` string,
  `shipping_days` bigint)
PARTITIONED BY (
  `year` string)
ROW FORMAT DELIMITED
  FIELDS TERMINATED BY ','
STORED AS INPUTFORMAT
  'org.apache.hadoop.mapred.TextInputFormat'
OUTPUTFORMAT
  'org.apache.hadoop.hive.ql.io.HiveIgnoreKeyTextOutputFormat'
LOCATION
  's3://example-analytics-bucket/ecommerce/'
TBLPROPERTIES (
  'CrawlerSchemaDeserializerVersion'='1.0',
  'CrawlerSchemaSerializerVersion'='1.0',
  'UPDATED_BY_CRAWLER'='info50954-ecommerce-crawler',
  'areColumnsQuoted'='false',
  'averageRecordSize'='83',
  'classification'='csv',
  'columnsOrdered'='true',
  'compressionType'='none',
  'delimiter'=',',
  'objectCount'='1',
  'partition_filtering.enabled'='true',
  'recordCount'='1601',
  'sizeKey'='132922',
  'skip.header.line.count'='1',
  'typeOfData'='file');
