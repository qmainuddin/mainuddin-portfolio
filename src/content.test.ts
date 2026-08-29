import { describe, expect, it } from 'vitest';
import { capabilities, profile } from './content';

describe('portfolio content', () => {
  it('publishes the intended identity and secure external profile', () => {
    expect(profile.name).toBe('Mainuddin Talukdar');
    expect(profile.githubUrl).toMatch(/^https:\/\//);
    expect(capabilities).toHaveLength(3);
  });
});
