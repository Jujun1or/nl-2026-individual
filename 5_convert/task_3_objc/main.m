#import <Foundation/Foundation.h>

int main(void) {
  @autoreleasepool {
    NSString *input = @"5_convert/task_3_objc/contacts.csv";
    NSError *readError = nil;
    NSString *csv = [NSString stringWithContentsOfFile:input
                                              encoding:NSUTF8StringEncoding
                                                 error:&readError];
    if (csv == nil) {
      NSLog(@"Could not read input file: %@", [readError localizedDescription]);
      return 1;
    }

    NSMutableString *output = [NSMutableString string];
    NSArray *lines = [csv componentsSeparatedByCharactersInSet:
                      [NSCharacterSet newlineCharacterSet]];

    // The first row contains the CSV header.
    for (NSUInteger i = 1; i < [lines count]; i++) {
      NSString *line = [[lines objectAtIndex:i]
                        stringByTrimmingCharactersInSet:
                        [NSCharacterSet whitespaceAndNewlineCharacterSet]];
      if ([line length] == 0) {
        continue;
      }

      NSArray *fields = [line componentsSeparatedByString:@","];
      if ([fields count] < 3) {
        continue;
      }

      [output appendFormat:
       @"BEGIN:VCARD\nVERSION:3.0\nFN:%@\nTEL:%@\nEMAIL:%@\nEND:VCARD\n\n",
       [fields objectAtIndex:0], [fields objectAtIndex:1], [fields objectAtIndex:2]];
    }

    NSString *result = @"5_convert/task_3_objc/contacts.vcf";
    NSError *writeError = nil;
    if (![output writeToFile:result
                  atomically:YES
                    encoding:NSUTF8StringEncoding
                       error:&writeError]) {
      NSLog(@"Could not write output file: %@", [writeError localizedDescription]);
      return 1;
    }

    printf("vCard contacts saved to 5_convert/task_3_objc/contacts.vcf\n");
  }
  return 0;
}
