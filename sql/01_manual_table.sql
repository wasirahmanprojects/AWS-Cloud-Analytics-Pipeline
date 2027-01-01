-- Replace example bucket with your own.
CREATE EXTERNAL TABLE `info50954_analytics.ecommerce`(
  `order_id` string,
  `order_date` date,
  `product_category` string,
  `customer_region` string,
  `unit_price` decimal(10,2),
  `quantity` int,
  `total_order_value` decimal(10,2),
  `fulfilment_status` string,
  `shipping_days` int)
PARTITIONED BY (
  `year` string)
ROW FORMAT DELIMITED
  FIELDS TERMINATED BY ','
STORED AS INPUTFORMAT
  'org.apache.hadoop.mapred.TextInputFormat'
OUTPUTFORMAT
  'org.apache.hadoop.hive.ql.io.HiveIgnoreKeyTextOutputFormat'
LOCATION
  's3://example-analytics-bucket/ecommerce'
TBLPROPERTIES (
  'skip.header.line.count'='1');

MSCK REPAIR TABLE info50954_analytics.ecommerce;
