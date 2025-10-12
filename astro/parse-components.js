const fs = require('fs');
const path = require('path');

// Read the next-data.json file
const nextDataPath = path.join(__dirname, 'next-data.json');
const nextData = JSON.parse(fs.readFileSync(nextDataPath, 'utf-8'));

// Function to recursively find all component names
function findComponentNames(obj, components = new Set()) {
  if (typeof obj !== 'object' || obj === null) {
    return components;
  }

  // Check if this object has a componentName property
  if (obj.componentName) {
    components.add(obj.componentName);
  }

  // Recursively check all properties
  for (const key in obj) {
    if (obj.hasOwnProperty(key)) {
      findComponentNames(obj[key], components);
    }
  }

  return components;
}

// Extract component names
const componentNames = findComponentNames(nextData);

// Convert Set to sorted array
const sortedComponents = Array.from(componentNames).sort();

console.log('Found', sortedComponents.length, 'unique components:\n');
sortedComponents.forEach((name, index) => {
  console.log(`${index + 1}. ${name}`);
});

// Save to file
const outputPath = path.join(__dirname, 'components-list.txt');
fs.writeFileSync(outputPath, sortedComponents.join('\n'), 'utf-8');
console.log(`\nComponent list saved to: ${outputPath}`);
